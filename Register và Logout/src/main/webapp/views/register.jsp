<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib prefix="core3" uri="jakarta.tags.core"%>


	<form action="register" method="post">
		<h2>Tạo tài khoản mới </h2 >
			<core3:if test="${alert !=null}">
				<h3 class="alert alert
danger">${alert}</h3>
			</core3:if>
			<section>
				<label class="input login-input">
					<div class="input-group">
						<span class="input-group-addon"><i class="fa fa-user"></i></span>
						<input type="text" placeholder="Tài khoản" name="username"
							class="form-control">
					</div>
				</label>
			</section>
			
			<section>
				<label class="input login-input">
					<div class="input-group">
						<span class="input-group-addon"><i class="fa fa-user"></i></span>
						<input type="text" placeholder="Họ và tên" name="fullname"
							class="form-control">
					</div>
				</label>
			</section>
			
			<section>
				<label class="input login-input">
					<div class="input-group">
						<span class="input-group-addon"><i class="fa fa-user"></i></span>
						<input type="text" placeholder="Nhập Email" name="email"
							class="form-control">
					</div>
				</label>
			</section>
			
			<section>
				<label class="input login-input">
					<div class="input-group">
						<span class="input-group-addon"><i class="fa fa-user"></i></span>
						<input type="text" placeholder="Số điện thoại" name="phone"
							class="form-control">
					</div>
				</label>
			</section>
			
			<section>
				<label class="input login-input">
					<div class="input-group">
						<span class="input-group-addon"><i class="fa fa-user"></i></span>
						<input type="password" placeholder="Mật khẩu" name="password"
							class="form-control">
					</div>
				</label>
			</section>
			
			<section>
				<label class="input login-input">
					<div class="input-group">
						<span class="input-group-addon"><i class="fa fa-user"></i></span>
						<input type="password" placeholder="Nhập lại mật khẩu" name="password"
							class="form-control">
					</div>
				</label>
			</section>
			
			<section>
				<label class="input login-input">
					<div class="input-group">
						<span class="input-group-addon"><i class="fa fa-user"></i></span>
						<input type="submit" value="Tạo tài khoản" class="form-control">
					</div>
				</label>
			</section>
			
			<section>
			<label class="input login-input">
				<div class="input-group">
					<span class="input-group-addon"><i class="fa fa-user"></i></span> 
					<input type="submit" value="Nếu bạn đã có tài khoản? login">
				</div>
			</label>
		</section>
